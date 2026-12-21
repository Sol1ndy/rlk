# 구역 건설 (normal24_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -40 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -39 200 7 -37 200 10 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -26 200 10 -23 200 13 minecraft:moss_block
execute if score #zs room matches 3 run fill -25 200 3 -23 200 5 minecraft:gravel
execute if score #zs room matches 3 run fill -60 204 16 -60 206 18 minecraft:diorite
execute if score #zs room matches 3 run fill -60 208 2 -60 209 2 minecraft:moss_block
execute if score #zs room matches 3 run fill -60 202 8 -60 204 13 minecraft:calcite
execute if score #zs room matches 3 run fill -60 208 14 -60 208 18 minecraft:moss_block
execute if score #zs room matches 3 run fill -60 203 12 -60 205 16 minecraft:calcite
execute if score #zs room matches 3 run fill -59 201 0 -54 202 0 minecraft:prismarine
execute if score #zs room matches 3 run fill -54 209 0 -53 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -56 210 0 -53 210 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -57 210 19 -53 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -53 202 19 -53 205 19 minecraft:calcite
execute if score #zs room matches 3 run fill -44 209 19 -42 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 210 16 -21 210 19 minecraft:diorite
execute if score #zs room matches 3 run fill -21 204 5 -21 207 9 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -21 206 7 -21 206 11 minecraft:calcite
execute if score #zs room matches 3 run fill -21 210 14 -21 210 18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -33 207 0 -33 208 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -36 207 0 -33 207 0 minecraft:diorite
execute if score #zs room matches 3 run fill -24 206 0 -23 209 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -28 210 0 -27 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -39 203 0 -38 205 0 minecraft:calcite
execute if score #zs room matches 3 run fill -31 203 19 -31 205 19 minecraft:prismarine
execute if score #zs room matches 3 run fill -40 209 19 -39 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -32 204 19 -29 207 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -38 205 19 -38 205 19 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -25 205 19 -21 205 19 minecraft:calcite
execute if score #zs room matches 3 run fill -31 207 19 -26 210 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 3 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 4 run fill -52 201 3 -48 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 4 -53 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 4 -47 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 5 -54 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 5 -52 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 5 -48 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 5 -46 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 6 -55 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -45 201 6 -45 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 6 -30 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 7 -56 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 7 -35 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 7 -29 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 8 -52 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 8 -30 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 10 -33 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 11 -46 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 12 -47 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 13 -48 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 14 -49 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 16 -53 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 5 -49 201 13 minecraft:dirt
execute if score #zs room matches 4 run fill -51 202 5 -49 202 13 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 6 -52 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -52 202 6 -52 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 6 -48 201 12 minecraft:dirt
execute if score #zs room matches 4 run fill -48 202 6 -48 202 12 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 7 -47 201 11 minecraft:dirt
execute if score #zs room matches 4 run fill -47 202 7 -47 202 11 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 8 -46 201 10 minecraft:dirt
execute if score #zs room matches 4 run fill -46 202 8 -46 202 10 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 1 -52 206 1 minecraft:calcite
execute if score #zs room matches 4 run fill -52 207 1 -52 207 1 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 8 -33 206 9 minecraft:calcite
execute if score #zs room matches 4 run fill -34 207 8 -33 207 9 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 14 -26 206 15 minecraft:calcite
execute if score #zs room matches 4 run fill -27 207 14 -26 207 15 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 1 -50 206 1 minecraft:diorite
execute if score #zs room matches 4 run fill -51 207 1 -50 207 1 minecraft:podzol
execute if score #zs room matches 4 run fill -57 199 8 -56 199 15 minecraft:clay
execute if score #zs room matches 4 run fill -57 200 8 -56 200 15 minecraft:water
execute if score #zs room matches 4 run fill -28 199 9 -27 199 11 minecraft:clay
execute if score #zs room matches 4 run fill -28 200 9 -27 200 11 minecraft:water
execute if score #zs room matches 4 run fill -35 199 14 -33 199 18 minecraft:clay
execute if score #zs room matches 4 run fill -35 200 14 -33 200 18 minecraft:water
execute if score #zs room matches 4 run fill -47 199 15 -44 199 18 minecraft:clay
execute if score #zs room matches 4 run fill -47 200 15 -44 200 18 minecraft:water
execute if score #zs room matches 4 run fill -40 199 15 -36 199 18 minecraft:clay
execute if score #zs room matches 4 run fill -40 200 15 -36 200 18 minecraft:water
execute if score #zs room matches 4 run fill -32 199 15 -32 199 18 minecraft:clay
execute if score #zs room matches 4 run fill -32 200 15 -32 200 18 minecraft:water
execute if score #zs room matches 4 run fill -52 199 16 -48 199 18 minecraft:clay
execute if score #zs room matches 4 run fill -52 200 16 -48 200 18 minecraft:water
execute if score #zs room matches 4 run fill -43 199 16 -43 199 18 minecraft:clay
execute if score #zs room matches 4 run fill -43 200 16 -43 200 18 minecraft:water
execute if score #zs room matches 4 run fill -28 200 8 -28 200 8 minecraft:sand
execute if score #zs room matches 4 run fill -26 200 9 -26 200 12 minecraft:sand
execute if score #zs room matches 4 run fill -29 200 12 -29 200 12 minecraft:sand
execute if score #zs room matches 4 run fill -35 200 13 -32 200 13 minecraft:sand
execute if score #zs room matches 4 run fill -46 200 14 -45 200 14 minecraft:sand
execute if score #zs room matches 4 run fill -32 200 14 -31 200 14 minecraft:sand
execute if score #zs room matches 4 run fill -53 200 15 -53 200 15 minecraft:sand
execute if score #zs room matches 4 run fill -43 200 15 -41 200 15 minecraft:sand
execute if score #zs room matches 4 run fill -31 200 15 -31 200 18 minecraft:sand
execute if score #zs room matches 4 run fill -42 200 16 -41 200 18 minecraft:sand
execute if score #zs room matches 4 run setblock -56 200 14 minecraft:seagrass
execute if score #zs room matches 4 run setblock -51 200 18 minecraft:seagrass
execute if score #zs room matches 4 run setblock -48 200 16 minecraft:seagrass
execute if score #zs room matches 4 run setblock -48 200 18 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -47 200 17 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -46 200 15 minecraft:seagrass
execute if score #zs room matches 4 run setblock -46 200 16 minecraft:seagrass
execute if score #zs room matches 4 run setblock -44 200 15 minecraft:seagrass
execute if score #zs room matches 4 run setblock -44 200 18 minecraft:seagrass
execute if score #zs room matches 4 run setblock -39 200 18 minecraft:seagrass
execute if score #zs room matches 4 run setblock -37 200 15 minecraft:seagrass
execute if score #zs room matches 4 run setblock -37 200 18 minecraft:seagrass
execute if score #zs room matches 4 run setblock -36 200 15 minecraft:seagrass
execute if score #zs room matches 4 run setblock -36 200 17 minecraft:seagrass
execute if score #zs room matches 4 run setblock -36 200 18 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -34 200 17 minecraft:seagrass
execute if score #zs room matches 4 run setblock -33 200 14 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -33 200 15 minecraft:seagrass
execute if score #zs room matches 4 run setblock -32 200 15 minecraft:seagrass
execute if score #zs room matches 4 run setblock -28 200 9 minecraft:seagrass
execute if score #zs room matches 4 positioned -42 201 3 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned -50 203 9 run function rlk:room/prop/fo_crates
execute if score #zs room matches 4 positioned -57 201 1 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned -59 201 6 run function rlk:room/prop/fo_crates
execute if score #zs room matches 4 positioned -43 201 1 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 4 positioned -31 202 6 run function rlk:room/prop/fo_rock
execute if score #zs room matches 4 positioned -39 201 4 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 4 positioned -22 201 3 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 4 positioned -46 201 3 run function rlk:room/prop/fo_crates
execute if score #zs room matches 4 positioned -47 201 2 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -55 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -44 201 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -22 201 9 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -28 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -29 201 16 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -37 201 12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -26 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -56 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -57 201 7 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -26 201 17 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -43 201 11 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -40 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -58 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -32 201 13 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -35 201 3 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -58 201 4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -29 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -28 201 4 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -40 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 run setblock -51 208 1 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -50 208 1 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -34 208 9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -33 208 8 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -33 208 9 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -27 208 14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -27 208 15 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -26 208 14 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 5 positioned -25 201 6 run function rlk:room/prop/fo_tree_b
return 5
