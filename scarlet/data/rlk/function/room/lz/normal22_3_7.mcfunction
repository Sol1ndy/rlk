# 구역 건설 (normal22_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 18 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 2 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -39 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -39 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -28 200 2 -27 200 4 minecraft:calcite
execute if score #zs room matches 4 run fill -39 200 17 -38 200 19 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -34 200 9 -30 200 10 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -27 200 36 -23 200 38 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -44 200 8 -42 200 10 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -60 202 1 -60 205 4 minecraft:calcite
execute if score #zs room matches 4 run fill -60 206 16 -60 206 19 minecraft:prismarine
execute if score #zs room matches 4 run fill -60 201 6 -60 204 10 minecraft:prismarine
execute if score #zs room matches 4 run fill -54 205 0 -51 208 0 minecraft:calcite
execute if score #zs room matches 4 run fill -59 202 0 -54 203 0 minecraft:diorite
execute if score #zs room matches 4 run fill -44 210 0 -43 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 0 -56 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -56 203 0 -52 203 0 minecraft:prismarine
execute if score #zs room matches 4 run fill -45 209 19 -41 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -46 209 19 -46 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -55 205 19 -50 206 19 minecraft:calcite
execute if score #zs room matches 4 run fill -59 203 19 -59 203 19 minecraft:calcite
execute if score #zs room matches 4 run fill -21 207 3 -21 209 8 minecraft:calcite
execute if score #zs room matches 4 run fill -21 210 11 -21 210 13 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 209 5 -21 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 210 10 -21 210 12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 205 18 -21 208 18 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 201 17 -21 203 19 minecraft:diorite
execute if score #zs room matches 4 run fill -40 206 0 -38 207 0 minecraft:calcite
execute if score #zs room matches 4 run fill -31 210 0 -29 210 0 minecraft:diorite
execute if score #zs room matches 4 run fill -26 203 0 -24 204 0 minecraft:diorite
execute if score #zs room matches 4 run fill -33 210 0 -33 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -39 210 0 -38 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -29 201 0 -29 203 0 minecraft:diorite
execute if score #zs room matches 4 run fill -40 205 32 -40 206 36 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -40 210 33 -40 210 36 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 27 -40 210 32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 209 35 -40 210 36 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 204 25 -21 204 30 minecraft:calcite
execute if score #zs room matches 4 run fill -21 208 24 -21 210 25 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -21 210 26 -21 210 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -26 210 39 -24 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -34 210 39 -33 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -25 209 39 -21 210 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 4 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 4 run fill -24 201 1 -24 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 3 -50 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 6 -25 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 8 -45 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 9 -48 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 15 -26 201 15 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 15 -22 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 16 -33 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 16 -26 201 16 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 16 -24 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 17 -43 201 18 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 17 -35 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 17 -26 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 17 -23 201 17 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 18 -36 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 18 -26 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 19 -37 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 19 -27 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 19 -25 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 20 -31 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 23 -36 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 25 -35 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 26 -33 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 27 -32 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 27 -29 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 1 -22 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 1 -22 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 6 -24 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 6 -24 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 16 -30 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 16 -30 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 17 -33 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 17 -33 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 17 -28 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 17 -28 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 18 -35 201 24 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 18 -35 202 24 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 18 -30 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 18 -30 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 18 -27 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 18 -27 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 19 -34 201 19 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 19 -34 202 19 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 19 -31 201 19 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 19 -31 202 19 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 20 -36 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 20 -36 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 20 -32 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 20 -32 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 23 -34 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 23 -34 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 24 -33 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 24 -33 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 18 -31 202 18 minecraft:dirt
execute if score #zs room matches 5 run fill -32 203 18 -31 203 18 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 19 -32 202 19 minecraft:dirt
execute if score #zs room matches 5 run fill -33 203 19 -32 203 19 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 20 -33 202 22 minecraft:dirt
execute if score #zs room matches 5 run fill -34 203 20 -33 203 22 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 23 -33 202 23 minecraft:dirt
execute if score #zs room matches 5 run fill -33 203 23 -33 203 23 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 28 -38 206 29 minecraft:calcite
execute if score #zs room matches 5 run fill -39 207 28 -38 207 29 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 26 -38 206 27 minecraft:diorite
execute if score #zs room matches 5 run fill -39 207 26 -38 207 27 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 10 -36 207 11 minecraft:calcite
execute if score #zs room matches 5 run fill -37 208 10 -36 208 11 minecraft:podzol
execute if score #zs room matches 5 run fill -58 186 0 -52 199 10 minecraft:stone
execute if score #zs room matches 6 run fill -48 186 0 -40 199 6 minecraft:stone
execute if score #zs room matches 7 run fill -58 186 12 -52 199 19 minecraft:stone
execute if score #zs room matches 7 run fill -30 186 29 -21 199 33 minecraft:stone
execute if score #zs room matches 8 run fill -57 186 1 -53 186 9 minecraft:clay
execute if score #zs room matches 8 run fill -57 187 1 -53 188 9 minecraft:water
execute if score #zs room matches 8 run fill -57 189 1 -53 201 9 minecraft:air
execute if score #zs room matches 9 run fill -47 186 1 -41 186 5 minecraft:clay
execute if score #zs room matches 9 run fill -47 187 1 -41 188 5 minecraft:water
execute if score #zs room matches 9 run fill -47 189 1 -41 201 5 minecraft:air
execute if score #zs room matches 9 run fill -57 186 13 -53 186 18 minecraft:clay
execute if score #zs room matches 9 run fill -57 187 13 -53 188 18 minecraft:water
execute if score #zs room matches 9 run fill -57 189 13 -53 201 18 minecraft:air
execute if score #zs room matches 10 run fill -29 186 30 -22 186 32 minecraft:clay
execute if score #zs room matches 10 run fill -29 187 30 -22 188 32 minecraft:water
execute if score #zs room matches 10 run fill -29 189 30 -22 201 32 minecraft:air
execute if score #zs room matches 10 run fill -38 199 1 -37 199 6 minecraft:clay
execute if score #zs room matches 10 run fill -38 200 1 -37 200 6 minecraft:water
execute if score #zs room matches 10 run fill -45 199 11 -43 199 16 minecraft:clay
execute if score #zs room matches 10 run fill -45 200 11 -43 200 16 minecraft:water
execute if score #zs room matches 10 run fill -46 199 12 -46 199 16 minecraft:clay
execute if score #zs room matches 10 run fill -46 200 12 -46 200 16 minecraft:water
execute if score #zs room matches 10 run fill -42 199 12 -42 199 15 minecraft:clay
execute if score #zs room matches 10 run fill -42 200 12 -42 200 15 minecraft:water
execute if score #zs room matches 10 run fill -47 199 13 -47 199 16 minecraft:clay
execute if score #zs room matches 10 run fill -47 200 13 -47 200 16 minecraft:water
execute if score #zs room matches 10 run fill -41 199 13 -40 199 14 minecraft:clay
execute if score #zs room matches 10 run fill -41 200 13 -40 200 14 minecraft:water
execute if score #zs room matches 10 run fill -36 199 14 -35 199 15 minecraft:clay
execute if score #zs room matches 10 run fill -36 200 14 -35 200 15 minecraft:water
execute if score #zs room matches 10 run fill -41 199 15 -41 199 15 minecraft:clay
execute if score #zs room matches 10 run fill -41 200 15 -41 200 15 minecraft:water
execute if score #zs room matches 10 run fill -34 199 29 -32 199 35 minecraft:clay
execute if score #zs room matches 10 run fill -34 200 29 -32 200 35 minecraft:water
execute if score #zs room matches 10 run fill -35 199 30 -35 199 38 minecraft:clay
execute if score #zs room matches 10 run fill -35 200 30 -35 200 38 minecraft:water
execute if score #zs room matches 10 run fill -37 199 31 -36 199 34 minecraft:clay
execute if score #zs room matches 10 run fill -37 200 31 -36 200 34 minecraft:water
execute if score #zs room matches 10 run fill -36 199 35 -36 199 38 minecraft:clay
execute if score #zs room matches 10 run fill -36 200 35 -36 200 38 minecraft:water
execute if score #zs room matches 10 run fill -31 199 35 -31 199 35 minecraft:clay
execute if score #zs room matches 10 run fill -31 200 35 -31 200 35 minecraft:water
execute if score #zs room matches 10 run fill -34 199 36 -34 199 38 minecraft:clay
execute if score #zs room matches 10 run fill -34 200 36 -34 200 38 minecraft:water
execute if score #zs room matches 10 run fill -38 200 13 -38 200 14 minecraft:spruce_planks
execute if score #zs room matches 10 run fill -39 200 14 -39 200 15 minecraft:spruce_planks
execute if score #zs room matches 10 run fill -37 200 14 -37 200 15 minecraft:spruce_planks
execute if score #zs room matches 10 run fill -36 200 6 -36 200 7 minecraft:sand
execute if score #zs room matches 10 run fill -45 200 10 -43 200 10 minecraft:sand
execute if score #zs room matches 10 run fill -47 200 11 -47 200 12 minecraft:sand
execute if score #zs room matches 10 run fill -41 200 11 -41 200 11 minecraft:sand
execute if score #zs room matches 10 run fill -42 200 16 -42 200 17 minecraft:sand
execute if score #zs room matches 10 run fill -35 200 28 -35 200 29 minecraft:sand
execute if score #zs room matches 10 run fill -32 200 28 -32 200 28 minecraft:sand
execute if score #zs room matches 10 run fill -36 200 30 -36 200 30 minecraft:sand
execute if score #zs room matches 10 run fill -33 200 36 -32 200 36 minecraft:sand
execute if score #zs room matches 10 run fill -30 200 36 -30 200 36 minecraft:sand
execute if score #zs room matches 10 run setblock -47 200 14 minecraft:seagrass
execute if score #zs room matches 10 run setblock -46 200 13 minecraft:seagrass
execute if score #zs room matches 10 run setblock -46 200 14 minecraft:seagrass
execute if score #zs room matches 10 run setblock -46 200 15 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 10 run setblock -45 200 12 minecraft:seagrass
execute if score #zs room matches 10 run setblock -41 200 14 minecraft:seagrass
execute if score #zs room matches 10 run setblock -41 200 15 minecraft:seagrass
execute if score #zs room matches 10 run setblock -37 200 5 minecraft:seagrass
execute if score #zs room matches 10 run setblock -36 200 38 minecraft:seagrass
execute if score #zs room matches 10 run setblock -35 200 15 minecraft:seagrass
execute if score #zs room matches 10 run setblock -35 200 30 minecraft:seagrass
execute if score #zs room matches 10 run setblock -34 200 29 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 10 run setblock -34 200 35 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 10 run setblock -34 200 37 minecraft:seagrass
execute if score #zs room matches 10 run setblock -34 200 38 minecraft:seagrass
execute if score #zs room matches 10 run setblock -33 200 35 minecraft:seagrass
execute if score #zs room matches 10 positioned -35 202 26 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned -28 201 22 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -54 201 12 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -27 202 15 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 10 positioned -25 201 35 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned -36 202 23 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned -40 201 10 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -25 201 38 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned -27 201 29 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned -28 201 38 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 10 positioned -25 202 11 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -52 201 8 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -50 202 5 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -22 201 36 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -26 201 37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -23 201 27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -24 201 21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -27 202 19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -33 202 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -38 201 16 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -50 202 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -57 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -46 202 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -22 203 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -36 202 19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -59 201 16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -22 203 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -53 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -46 202 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -34 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -46 201 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -51 201 13 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -54 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -28 201 6 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -23 201 24 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -41 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -56 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 run setblock -39 208 26 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -39 208 28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -38 208 29 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -37 209 10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -37 209 11 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -36 209 10 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -36 209 11 minecraft:birch_leaves[persistent=true] keep
return 11
