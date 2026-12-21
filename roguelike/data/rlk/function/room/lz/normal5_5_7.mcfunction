# 구역 건설 (normal5_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -22 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 31 200 -57 34 200 -56 minecraft:moss_block
execute if score #zs room matches 4 run fill 33 200 -38 35 200 -36 minecraft:calcite
execute if score #zs room matches 4 run fill 33 200 -59 34 200 -57 minecraft:calcite
execute if score #zs room matches 4 run fill 29 200 -31 32 200 -29 minecraft:gravel
execute if score #zs room matches 4 run fill 17 200 -35 21 200 -32 minecraft:moss_block
execute if score #zs room matches 4 run fill 12 200 -24 15 200 -22 minecraft:calcite
execute if score #zs room matches 4 run fill 0 210 -38 0 210 -34 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -31 0 210 -26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 205 -33 0 208 -30 minecraft:calcite
execute if score #zs room matches 4 run fill 0 202 -34 0 203 -34 minecraft:diorite
execute if score #zs room matches 4 run fill 5 209 -40 5 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 -40 19 204 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 3 202 -40 3 202 -40 minecraft:diorite
execute if score #zs room matches 4 run fill 12 204 -21 15 206 -21 minecraft:calcite
execute if score #zs room matches 4 run fill 8 207 -21 10 210 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 5 210 -21 9 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 201 -54 20 201 -52 minecraft:prismarine
execute if score #zs room matches 4 run fill 20 207 -55 20 207 -53 minecraft:calcite
execute if score #zs room matches 4 run fill 20 204 -50 20 204 -46 minecraft:diorite
execute if score #zs room matches 4 run fill 20 209 -57 20 210 -52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -53 39 210 -53 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 203 -58 39 205 -56 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 210 -54 39 210 -51 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -48 39 210 -47 minecraft:diorite
execute if score #zs room matches 4 run fill 39 206 -47 39 206 -46 minecraft:calcite
execute if score #zs room matches 4 run fill 21 210 -60 24 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 25 210 -60 29 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 32 210 -60 35 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 32 208 -60 35 209 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 204 -25 39 207 -21 minecraft:prismarine
execute if score #zs room matches 4 run fill 39 204 -36 39 204 -33 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 210 -31 39 210 -26 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 201 -32 39 201 -28 minecraft:diorite
execute if score #zs room matches 4 run fill 33 204 -21 35 204 -21 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 31 210 -21 33 210 -21 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 34 202 -21 34 205 -21 minecraft:prismarine
execute if score #zs room matches 4 run fill 24 209 -21 29 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 34 203 -21 36 205 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 38 210 -21 39 210 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -39 19 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 32 201 -54 36 201 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 -53 32 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 -53 37 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -52 31 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 37 201 -52 38 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 -51 30 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 -51 38 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -48 31 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -48 37 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -47 32 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -47 36 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -46 35 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -27 18 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -26 19 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -26 35 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -25 16 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -25 20 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -25 34 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -24 21 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -23 34 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -22 33 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -53 35 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -53 35 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -52 32 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -52 32 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -52 36 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -52 36 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -51 31 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -51 31 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -51 37 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 -51 37 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -25 18 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 -25 18 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -24 19 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 -24 19 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -55 27 205 -55 minecraft:calcite
execute if score #zs room matches 5 run fill 26 206 -55 27 206 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -54 26 205 -53 minecraft:calcite
execute if score #zs room matches 5 run fill 25 206 -54 26 206 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -31 38 205 -28 minecraft:calcite
execute if score #zs room matches 5 run fill 38 206 -31 38 206 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -28 24 205 -27 minecraft:calcite
execute if score #zs room matches 5 run fill 23 206 -28 24 206 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -54 27 205 -54 minecraft:diorite
execute if score #zs room matches 5 run fill 27 206 -54 27 206 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -55 31 207 -54 minecraft:calcite
execute if score #zs room matches 5 run fill 30 208 -55 31 208 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -48 38 207 -44 minecraft:calcite
execute if score #zs room matches 5 run fill 38 208 -48 38 208 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 21 199 -51 24 199 -42 minecraft:clay
execute if score #zs room matches 5 run fill 21 200 -51 24 200 -42 minecraft:water
execute if score #zs room matches 5 run fill 25 199 -50 25 199 -43 minecraft:clay
execute if score #zs room matches 5 run fill 25 200 -50 25 200 -43 minecraft:water
execute if score #zs room matches 5 run fill 31 199 -45 35 199 -42 minecraft:clay
execute if score #zs room matches 5 run fill 31 200 -45 35 200 -42 minecraft:water
execute if score #zs room matches 5 run fill 32 199 -41 34 199 -41 minecraft:clay
execute if score #zs room matches 5 run fill 32 200 -41 34 200 -41 minecraft:water
execute if score #zs room matches 5 run fill 31 199 -38 33 199 -37 minecraft:clay
execute if score #zs room matches 5 run fill 31 200 -38 33 200 -37 minecraft:water
execute if score #zs room matches 5 run fill 29 199 -37 30 199 -36 minecraft:clay
execute if score #zs room matches 5 run fill 29 200 -37 30 200 -36 minecraft:water
execute if score #zs room matches 5 run fill 34 199 -37 38 199 -36 minecraft:clay
execute if score #zs room matches 5 run fill 34 200 -37 38 200 -36 minecraft:water
execute if score #zs room matches 5 run fill 20 199 -36 22 199 -35 minecraft:clay
execute if score #zs room matches 5 run fill 20 200 -36 22 200 -35 minecraft:water
execute if score #zs room matches 5 run fill 25 199 -36 28 199 -35 minecraft:clay
execute if score #zs room matches 5 run fill 25 200 -36 28 200 -35 minecraft:water
execute if score #zs room matches 5 run fill 23 199 -35 24 199 -34 minecraft:clay
execute if score #zs room matches 5 run fill 23 200 -35 24 200 -34 minecraft:water
execute if score #zs room matches 5 run fill 21 200 -52 23 200 -52 minecraft:sand
execute if score #zs room matches 5 run fill 25 200 -51 26 200 -51 minecraft:sand
execute if score #zs room matches 5 run fill 26 200 -50 26 200 -42 minecraft:sand
execute if score #zs room matches 5 run fill 30 200 -46 31 200 -46 minecraft:sand
execute if score #zs room matches 5 run fill 30 200 -45 30 200 -45 minecraft:sand
execute if score #zs room matches 5 run fill 36 200 -44 36 200 -41 minecraft:sand
execute if score #zs room matches 5 run fill 30 200 -43 30 200 -41 minecraft:sand
execute if score #zs room matches 5 run fill 25 200 -42 25 200 -41 minecraft:sand
execute if score #zs room matches 5 run fill 21 200 -41 24 200 -41 minecraft:sand
execute if score #zs room matches 5 run fill 31 200 -41 31 200 -40 minecraft:sand
execute if score #zs room matches 5 run fill 35 200 -41 35 200 -41 minecraft:sand
execute if score #zs room matches 5 run fill 32 200 -40 34 200 -40 minecraft:sand
execute if score #zs room matches 5 run setblock 21 200 -48 minecraft:seagrass
execute if score #zs room matches 5 run setblock 22 200 -44 minecraft:seagrass
execute if score #zs room matches 5 run setblock 23 200 -43 minecraft:seagrass
execute if score #zs room matches 5 run setblock 24 200 -50 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 5 run setblock 24 200 -48 minecraft:seagrass
execute if score #zs room matches 5 run setblock 24 200 -47 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 5 run setblock 24 200 -43 minecraft:seagrass
execute if score #zs room matches 5 run setblock 25 200 -47 minecraft:seagrass
execute if score #zs room matches 5 run setblock 25 200 -44 minecraft:seagrass
execute if score #zs room matches 5 run setblock 27 200 -36 minecraft:seagrass
execute if score #zs room matches 5 run setblock 32 200 -44 minecraft:seagrass
execute if score #zs room matches 5 run setblock 34 200 -44 minecraft:seagrass
execute if score #zs room matches 5 run setblock 34 200 -36 minecraft:seagrass
execute if score #zs room matches 5 run setblock 36 200 -37 minecraft:seagrass
execute if score #zs room matches 5 run setblock 38 200 -37 minecraft:seagrass
execute if score #zs room matches 5 run setblock 38 200 -36 minecraft:seagrass
execute if score #zs room matches 5 positioned 14 201 -35 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 5 positioned 10 201 -35 run function rlk:room/prop/fo_rock
execute if score #zs room matches 5 positioned 8 201 -27 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned 10 201 -39 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 5 positioned 29 202 -24 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned 14 201 -32 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 5 positioned 20 201 -26 run function rlk:room/prop/fo_crates
execute if score #zs room matches 5 positioned 34 203 -50 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 5 positioned 2 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 21 201 -59 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 14 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 29 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 24 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 8 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 37 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 16 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 12 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 26 201 -52 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 37 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 31 202 -53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 19 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 17 203 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 13 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 18 201 -37 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 12 201 -33 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 19 201 -33 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 10 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 18 202 -26 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 28 202 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 26 201 -37 run function rlk:room/prop/fo_white
execute if score #zs room matches 5 positioned 17 201 -38 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 23 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 23 201 -57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 positioned 2 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 17 203 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 25 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 5 run setblock 24 207 -28 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 25 207 -53 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 26 207 -55 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 26 207 -53 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 30 209 -54 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 31 209 -54 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 38 209 -47 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 38 209 -46 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 38 209 -45 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 38 207 -30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 38 207 -28 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned 24 201 -38 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 6 positioned 27 201 -41 run function rlk:room/prop/fo_tree
return 6
