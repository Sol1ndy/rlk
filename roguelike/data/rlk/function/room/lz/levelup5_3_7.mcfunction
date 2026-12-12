# 구역 건설 (levelup5_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -42 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -42 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 39 -41 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 20 -41 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 20 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 20 -22 209 20 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -40 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -28 200 26 -25 200 28 minecraft:moss_block
execute if score #zs room matches 4 run fill -57 200 15 -56 200 16 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -24 200 22 -23 200 23 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 209 7 -60 210 10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 207 10 -60 209 11 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -60 201 3 -60 204 6 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -60 206 6 -60 206 7 minecraft:prismarine
execute if score #zs room matches 4 run fill -60 205 7 -60 208 7 minecraft:prismarine
execute if score #zs room matches 4 run fill -60 201 9 -60 203 13 minecraft:moss_block
execute if score #zs room matches 4 run fill -41 203 14 -41 206 14 minecraft:calcite
execute if score #zs room matches 4 run fill -41 210 9 -41 210 12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 204 1 -41 206 5 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -41 209 6 -41 210 10 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -41 208 6 -41 210 7 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -41 210 10 -41 210 14 minecraft:diorite
execute if score #zs room matches 4 run fill -45 209 0 -45 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -57 207 0 -53 207 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -43 202 0 -42 203 0 minecraft:diorite
execute if score #zs room matches 4 run fill -60 210 20 -60 210 22 minecraft:calcite
execute if score #zs room matches 4 run fill -60 209 26 -60 210 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 209 35 -60 210 36 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 207 31 -60 210 34 minecraft:calcite
execute if score #zs room matches 4 run fill -60 210 24 -60 210 27 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 207 37 -60 209 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -47 206 39 -45 209 39 minecraft:diorite
execute if score #zs room matches 4 run fill -46 209 39 -43 210 39 minecraft:prismarine
execute if score #zs room matches 4 run fill -50 209 39 -47 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 210 31 -21 210 35 minecraft:prismarine
execute if score #zs room matches 4 run fill -21 210 22 -21 210 26 minecraft:diorite
execute if score #zs room matches 4 run fill -21 205 34 -21 205 35 minecraft:diorite
execute if score #zs room matches 4 run fill -21 201 26 -21 202 31 minecraft:diorite
execute if score #zs room matches 4 run fill -38 204 20 -33 204 20 minecraft:diorite
execute if score #zs room matches 4 run fill -33 205 20 -32 207 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -34 203 20 -34 204 20 minecraft:diorite
execute if score #zs room matches 4 run fill -28 207 39 -25 210 39 minecraft:diorite
execute if score #zs room matches 4 run fill -33 206 39 -33 207 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -34 210 39 -29 210 39 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -29 208 39 -25 210 39 minecraft:prismarine
execute if score #zs room matches 4 run fill -37 207 39 -33 207 39 minecraft:calcite
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 1 -42 210 19 minecraft:air
execute if score #zs room matches 4 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 20 -41 210 38 minecraft:air
execute if score #zs room matches 4 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 4 run fill -57 201 11 -57 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 13 -52 201 20 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 20 -53 201 20 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 21 -56 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 21 -47 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 22 -55 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 22 -48 201 22 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 22 -39 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 23 -51 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 23 -44 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 23 -38 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 24 -45 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 24 -43 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 24 -41 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 25 -46 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 27 -56 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 28 -57 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 28 -55 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 29 -58 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 29 -44 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 30 -59 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 30 -43 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 31 -42 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 31 -29 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 32 -39 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 32 -34 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 32 -29 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 33 -58 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 33 -38 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 33 -30 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 33 -28 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 34 -56 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 34 -37 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 35 -56 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 21 -52 201 21 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 21 -52 202 21 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 22 -50 201 22 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 22 -50 202 22 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 24 -42 201 30 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 24 -42 202 30 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 25 -43 201 29 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 25 -43 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 26 -44 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 26 -44 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 29 -56 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 29 -56 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 30 -58 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 30 -58 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 32 -30 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 32 -30 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 22 -49 207 24 minecraft:calcite
execute if score #zs room matches 5 run fill -49 208 22 -49 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 23 -50 207 23 minecraft:calcite
execute if score #zs room matches 5 run fill -50 208 23 -50 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 23 -48 207 23 minecraft:calcite
execute if score #zs room matches 5 run fill -48 208 23 -48 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill -50 186 14 -43 199 19 minecraft:stone
execute if score #zs room matches 5 run fill -33 186 20 -28 199 29 minecraft:stone
execute if score #zs room matches 6 run fill -49 186 15 -44 186 18 minecraft:clay
execute if score #zs room matches 6 run fill -49 187 15 -44 188 18 minecraft:water
execute if score #zs room matches 6 run fill -49 189 15 -44 201 18 minecraft:air
execute if score #zs room matches 6 run fill -32 186 21 -29 186 28 minecraft:clay
execute if score #zs room matches 7 run fill -32 187 21 -29 188 28 minecraft:water
execute if score #zs room matches 7 run fill -32 189 21 -29 201 28 minecraft:air
execute if score #zs room matches 7 run fill -56 199 11 -54 199 14 minecraft:clay
execute if score #zs room matches 7 run fill -56 200 11 -54 200 14 minecraft:water
execute if score #zs room matches 7 run fill -53 199 12 -52 199 12 minecraft:clay
execute if score #zs room matches 7 run fill -53 200 12 -52 200 12 minecraft:water
execute if score #zs room matches 7 run fill -59 199 13 -57 199 14 minecraft:clay
execute if score #zs room matches 7 run fill -59 200 13 -57 200 14 minecraft:water
execute if score #zs room matches 7 run fill -53 199 13 -53 199 14 minecraft:clay
execute if score #zs room matches 7 run fill -53 200 13 -53 200 14 minecraft:water
execute if score #zs room matches 7 run fill -40 199 27 -35 199 31 minecraft:clay
execute if score #zs room matches 7 run fill -40 200 27 -35 200 31 minecraft:water
execute if score #zs room matches 7 run fill -44 199 33 -43 199 33 minecraft:clay
execute if score #zs room matches 7 run fill -44 200 33 -43 200 33 minecraft:water
execute if score #zs room matches 7 run fill -55 199 35 -46 199 38 minecraft:clay
execute if score #zs room matches 7 run fill -55 200 35 -46 200 38 minecraft:water
execute if score #zs room matches 7 run fill -45 199 36 -43 199 38 minecraft:clay
execute if score #zs room matches 7 run fill -45 200 36 -43 200 38 minecraft:water
execute if score #zs room matches 7 run fill -44 200 34 -43 200 34 minecraft:spruce_planks
execute if score #zs room matches 7 run fill -45 200 35 -44 200 35 minecraft:spruce_planks
execute if score #zs room matches 7 run fill -56 200 10 -56 200 10 minecraft:sand
execute if score #zs room matches 7 run fill -57 200 12 -57 200 12 minecraft:sand
execute if score #zs room matches 7 run fill -56 200 15 -54 200 15 minecraft:sand
execute if score #zs room matches 7 run fill -40 200 26 -35 200 26 minecraft:sand
execute if score #zs room matches 7 run fill -34 200 31 -34 200 31 minecraft:sand
execute if score #zs room matches 7 run fill -38 200 32 -38 200 32 minecraft:sand
execute if score #zs room matches 7 run fill -45 200 34 -45 200 34 minecraft:sand
execute if score #zs room matches 7 run fill -43 200 35 -43 200 35 minecraft:sand
execute if score #zs room matches 7 run fill -56 200 36 -56 200 38 minecraft:sand
execute if score #zs room matches 7 run setblock -55 200 38 minecraft:seagrass
execute if score #zs room matches 7 run setblock -53 200 37 minecraft:seagrass
execute if score #zs room matches 7 run setblock -52 200 36 minecraft:seagrass
execute if score #zs room matches 7 run setblock -51 200 38 minecraft:seagrass
execute if score #zs room matches 7 run setblock -49 200 38 minecraft:seagrass
execute if score #zs room matches 7 run setblock -48 200 37 minecraft:seagrass
execute if score #zs room matches 7 run setblock -47 200 36 minecraft:seagrass
execute if score #zs room matches 7 run setblock -44 200 33 minecraft:seagrass
execute if score #zs room matches 7 run setblock -44 200 38 minecraft:seagrass
execute if score #zs room matches 7 run setblock -43 200 33 minecraft:seagrass
execute if score #zs room matches 7 run setblock -40 200 29 minecraft:seagrass
execute if score #zs room matches 7 run setblock -40 200 30 minecraft:seagrass
execute if score #zs room matches 7 run setblock -37 200 27 minecraft:seagrass
execute if score #zs room matches 7 run setblock -36 200 31 minecraft:seagrass
execute if score #zs room matches 7 run setblock -35 200 27 minecraft:seagrass
execute if score #zs room matches 7 positioned -41 202 23 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -42 201 11 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned -57 201 24 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned -28 201 32 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned -56 201 8 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned -45 202 24 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -49 201 11 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -23 201 38 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned -29 201 29 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 7 positioned -28 201 24 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 7 positioned -54 201 17 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned -37 201 23 run function rlk:room/prop/fo_rock
execute if score #zs room matches 7 positioned -39 201 33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -52 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -41 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -46 201 17 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -52 201 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -52 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -39 201 34 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -28 201 32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -56 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -44 203 26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -45 202 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -44 202 25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -52 203 21 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -42 202 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -53 201 18 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -28 201 22 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -50 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -30 201 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -59 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -51 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -58 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -47 201 33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -44 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -44 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned -25 201 29 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned -26 201 30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 run setblock -49 209 22 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -49 209 23 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -49 209 24 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -48 209 23 minecraft:birch_leaves[persistent=true] keep
return 8
