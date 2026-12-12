# 구역 건설 (levelup9_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 2 run fill 20 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 21 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 30 200 -36 34 200 -34 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 12 200 -47 14 200 -46 minecraft:gravel
execute if score #zs room matches 4 run fill 24 200 -23 26 200 -22 minecraft:moss_block
execute if score #zs room matches 4 run fill 24 200 -27 26 200 -25 minecraft:moss_block
execute if score #zs room matches 4 run fill 36 200 -41 38 200 -39 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 6 200 -53 8 200 -51 minecraft:calcite
execute if score #zs room matches 4 run fill 0 210 -47 0 210 -47 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 0 206 -45 0 207 -41 minecraft:calcite
execute if score #zs room matches 4 run fill 0 201 -60 0 201 -60 minecraft:calcite
execute if score #zs room matches 4 run fill 11 209 -60 14 209 -60 minecraft:prismarine
execute if score #zs room matches 4 run fill 8 206 -41 13 209 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill 8 204 -41 11 205 -41 minecraft:diorite
execute if score #zs room matches 4 run fill 14 209 -41 19 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -58 39 210 -55 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 210 -49 39 210 -48 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -58 39 210 -54 minecraft:prismarine
execute if score #zs room matches 4 run fill 33 207 -60 36 209 -60 minecraft:diorite
execute if score #zs room matches 4 run fill 27 206 -60 30 207 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 209 -60 23 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 29 202 -60 34 202 -60 minecraft:prismarine
execute if score #zs room matches 4 run fill 28 202 -60 28 203 -60 minecraft:diorite
execute if score #zs room matches 4 run fill 20 202 -37 20 202 -37 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 210 -24 20 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 202 -32 20 202 -29 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 209 -30 39 210 -26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -37 39 210 -32 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 205 -34 39 206 -33 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 210 -29 39 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 30 210 -21 31 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 22 210 -21 27 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 32 201 -21 37 203 -21 minecraft:diorite
execute if score #zs room matches 4 run fill 28 209 -21 28 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 30 205 -21 30 206 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 24 201 -59 25 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 20 201 -58 23 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -58 26 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 -57 20 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 27 201 -57 27 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -55 16 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -54 13 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -54 18 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 -54 25 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -53 11 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -52 10 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -52 16 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -52 24 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -50 9 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -50 15 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -50 21 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 -45 19 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -33 29 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 28 201 -31 28 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -31 38 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -30 38 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -27 35 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -26 36 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -25 37 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -57 25 201 -57 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 -57 25 202 -57 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 -56 21 201 -53 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 -56 21 202 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 -56 25 201 -55 minecraft:dirt
execute if score #zs room matches 4 run fill 24 202 -56 25 202 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 -54 24 201 -53 minecraft:dirt
execute if score #zs room matches 4 run fill 22 202 -54 24 202 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 29 201 -31 29 201 -28 minecraft:dirt
execute if score #zs room matches 4 run fill 29 202 -31 29 202 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -30 30 201 -30 minecraft:dirt
execute if score #zs room matches 4 run fill 30 202 -30 30 202 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 -30 37 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -30 37 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -29 37 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -29 37 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -28 35 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -28 35 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -26 37 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 -26 37 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -29 30 202 -29 minecraft:dirt
execute if score #zs room matches 5 run fill 30 203 -29 30 203 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -29 35 202 -29 minecraft:dirt
execute if score #zs room matches 5 run fill 33 203 -29 35 203 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -59 23 207 -59 minecraft:calcite
execute if score #zs room matches 5 run fill 21 208 -59 23 208 -59 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -52 15 207 -51 minecraft:calcite
execute if score #zs room matches 5 run fill 15 208 -52 15 208 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -30 32 207 -29 minecraft:calcite
execute if score #zs room matches 5 run fill 31 208 -30 32 208 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -59 20 207 -59 minecraft:diorite
execute if score #zs room matches 5 run fill 18 208 -59 20 208 -59 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -56 23 207 -55 minecraft:diorite
execute if score #zs room matches 5 run fill 22 208 -56 23 208 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -52 14 207 -51 minecraft:diorite
execute if score #zs room matches 5 run fill 14 208 -52 14 208 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 31 186 -40 36 199 -33 minecraft:stone
execute if score #zs room matches 5 run fill 20 186 -39 26 199 -35 minecraft:stone
execute if score #zs room matches 6 run fill 28 186 -39 32 199 -35 minecraft:stone
execute if score #zs room matches 6 run fill 35 186 -39 39 199 -35 minecraft:stone
execute if score #zs room matches 6 run fill 32 186 -39 35 186 -34 minecraft:clay
execute if score #zs room matches 6 run fill 32 187 -39 35 188 -34 minecraft:water
execute if score #zs room matches 6 run fill 32 189 -39 35 201 -34 minecraft:air
execute if score #zs room matches 6 run fill 21 186 -38 25 186 -36 minecraft:clay
execute if score #zs room matches 6 run fill 21 187 -38 25 188 -36 minecraft:water
execute if score #zs room matches 6 run fill 21 189 -38 25 201 -36 minecraft:air
execute if score #zs room matches 6 run fill 29 186 -38 31 186 -36 minecraft:clay
execute if score #zs room matches 6 run fill 29 187 -38 31 188 -36 minecraft:water
execute if score #zs room matches 6 run fill 29 189 -38 31 201 -36 minecraft:air
execute if score #zs room matches 6 run fill 36 186 -38 38 186 -36 minecraft:clay
execute if score #zs room matches 6 run fill 36 187 -38 38 188 -36 minecraft:water
execute if score #zs room matches 7 run fill 36 189 -38 38 201 -36 minecraft:air
execute if score #zs room matches 7 run fill 27 199 -59 33 199 -58 minecraft:clay
execute if score #zs room matches 7 run fill 27 200 -59 33 200 -58 minecraft:water
execute if score #zs room matches 7 run fill 28 199 -57 33 199 -55 minecraft:clay
execute if score #zs room matches 7 run fill 28 200 -57 33 200 -55 minecraft:water
execute if score #zs room matches 7 run fill 24 199 -50 25 199 -48 minecraft:clay
execute if score #zs room matches 7 run fill 24 200 -50 25 200 -48 minecraft:water
execute if score #zs room matches 7 run fill 7 199 -49 8 199 -42 minecraft:clay
execute if score #zs room matches 7 run fill 7 200 -49 8 200 -42 minecraft:water
execute if score #zs room matches 7 run fill 9 199 -48 9 199 -42 minecraft:clay
execute if score #zs room matches 7 run fill 9 200 -48 9 200 -42 minecraft:water
execute if score #zs room matches 7 run fill 6 199 -47 6 199 -42 minecraft:clay
execute if score #zs room matches 7 run fill 6 200 -47 6 200 -42 minecraft:water
execute if score #zs room matches 7 run fill 10 199 -47 10 199 -45 minecraft:clay
execute if score #zs room matches 7 run fill 10 200 -47 10 200 -45 minecraft:water
execute if score #zs room matches 7 run fill 23 199 -47 24 199 -45 minecraft:clay
execute if score #zs room matches 7 run fill 23 200 -47 24 200 -45 minecraft:water
execute if score #zs room matches 7 run fill 28 199 -45 34 199 -43 minecraft:clay
execute if score #zs room matches 7 run fill 28 200 -45 34 200 -43 minecraft:water
execute if score #zs room matches 7 run fill 1 199 -44 5 199 -42 minecraft:clay
execute if score #zs room matches 7 run fill 1 200 -44 5 200 -42 minecraft:water
execute if score #zs room matches 7 run fill 22 199 -44 23 199 -41 minecraft:clay
execute if score #zs room matches 7 run fill 22 200 -44 23 200 -41 minecraft:water
execute if score #zs room matches 7 run fill 29 199 -42 33 199 -42 minecraft:clay
execute if score #zs room matches 7 run fill 29 200 -42 33 200 -42 minecraft:water
execute if score #zs room matches 7 run fill 26 199 -33 27 199 -31 minecraft:clay
execute if score #zs room matches 7 run fill 26 200 -33 27 200 -31 minecraft:water
execute if score #zs room matches 7 run fill 26 200 -59 26 200 -59 minecraft:sand
execute if score #zs room matches 7 run fill 34 200 -59 34 200 -55 minecraft:sand
execute if score #zs room matches 7 run fill 6 200 -50 6 200 -49 minecraft:sand
execute if score #zs room matches 7 run fill 8 200 -50 8 200 -50 minecraft:sand
execute if score #zs room matches 7 run fill 11 200 -47 11 200 -44 minecraft:sand
execute if score #zs room matches 7 run fill 27 200 -45 27 200 -42 minecraft:sand
execute if score #zs room matches 7 run fill 35 200 -45 35 200 -45 minecraft:sand
execute if score #zs room matches 7 run fill 10 200 -44 10 200 -42 minecraft:sand
execute if score #zs room matches 7 run fill 34 200 -42 35 200 -42 minecraft:sand
execute if score #zs room matches 7 run fill 25 200 -33 25 200 -31 minecraft:sand
execute if score #zs room matches 7 run fill 27 200 -30 27 200 -30 minecraft:sand
execute if score #zs room matches 7 run setblock 4 200 -42 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 7 run setblock 6 200 -42 minecraft:seagrass
execute if score #zs room matches 7 run setblock 7 200 -49 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 7 run setblock 8 200 -47 minecraft:seagrass
execute if score #zs room matches 7 run setblock 8 200 -44 minecraft:seagrass
execute if score #zs room matches 7 run setblock 9 200 -46 minecraft:seagrass
execute if score #zs room matches 7 run setblock 10 200 -47 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 7 run setblock 10 200 -45 minecraft:seagrass
execute if score #zs room matches 7 run setblock 22 200 -43 minecraft:seagrass
execute if score #zs room matches 7 run setblock 23 200 -45 minecraft:seagrass
execute if score #zs room matches 7 run setblock 24 200 -50 minecraft:seagrass
execute if score #zs room matches 7 run setblock 28 200 -59 minecraft:seagrass
execute if score #zs room matches 7 run setblock 28 200 -56 minecraft:seagrass
execute if score #zs room matches 7 run setblock 28 200 -43 minecraft:seagrass
execute if score #zs room matches 7 run setblock 29 200 -56 minecraft:seagrass
execute if score #zs room matches 7 run setblock 30 200 -44 minecraft:seagrass
execute if score #zs room matches 7 run setblock 32 200 -44 minecraft:seagrass
execute if score #zs room matches 7 run setblock 33 200 -55 minecraft:seagrass
execute if score #zs room matches 7 run setblock 33 200 -45 minecraft:seagrass
execute if score #zs room matches 7 run setblock 34 200 -45 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 7 positioned 1 201 -59 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 36 201 -55 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 7 positioned 23 201 -35 run function rlk:room/prop/fo_crates
execute if score #zs room matches 7 positioned 13 201 -45 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 7 positioned 19 202 -53 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 7 positioned 25 201 -29 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 19 202 -56 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 7 201 -55 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 7 positioned 11 201 -57 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 7 positioned 13 201 -48 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 38 201 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 28 202 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 37 201 -39 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 3 201 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 6 201 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 8 201 -51 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 24 202 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 20 202 -54 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 30 201 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 25 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 22 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 26 201 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 8 201 -51 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 18 202 -44 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 30 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 25 201 -47 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 24 201 -41 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 16 202 -50 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 38 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 14 201 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 35 202 -31 run function rlk:room/prop/fo_white
execute if score #zs room matches 7 positioned 38 201 -47 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 35 201 -59 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 positioned 28 202 -28 run function rlk:room/prop/fo_flower
execute if score #zs room matches 7 run setblock 15 209 -52 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 15 209 -51 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 20 209 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 23 209 -59 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 23 209 -56 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 31 209 -30 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 31 209 -29 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 32 209 -30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 32 209 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned 36 201 -46 run function rlk:room/prop/fo_tree_b
return 8
