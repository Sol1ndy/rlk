# 구역 건설 (normal24_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -41 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -42 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -39 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -39 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -47 200 -55 -45 200 -52 minecraft:calcite
execute if score #zs room matches 4 run fill -52 200 -45 -48 200 -44 minecraft:moss_block
execute if score #zs room matches 4 run fill -36 200 -36 -32 200 -35 minecraft:gravel
execute if score #zs room matches 4 run fill -60 209 -57 -60 210 -52 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -51 -60 210 -49 minecraft:calcite
execute if score #zs room matches 4 run fill -60 205 -55 -60 205 -51 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 209 -47 -60 210 -45 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 209 -45 -60 210 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 204 -52 -60 206 -50 minecraft:prismarine
execute if score #zs room matches 4 run fill -50 201 -60 -47 202 -60 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -57 210 -60 -56 210 -60 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -59 210 -60 -55 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -44 209 -60 -44 210 -60 minecraft:diorite
execute if score #zs room matches 4 run fill -50 209 -41 -48 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 207 -41 -56 208 -41 minecraft:diorite
execute if score #zs room matches 4 run fill -44 210 -41 -42 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -56 209 -41 -55 210 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 209 -49 -21 210 -49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 209 -51 -21 210 -46 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 207 -50 -21 209 -48 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 207 -46 -21 208 -43 minecraft:prismarine
execute if score #zs room matches 4 run fill -21 210 -60 -21 210 -58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -27 203 -60 -27 206 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -33 208 -60 -28 208 -60 minecraft:prismarine
execute if score #zs room matches 4 run fill -24 201 -60 -24 201 -60 minecraft:calcite
execute if score #zs room matches 4 run fill -40 210 -31 -40 210 -28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -38 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 207 -26 -40 209 -24 minecraft:diorite
execute if score #zs room matches 4 run fill -40 209 -37 -40 210 -33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 210 -32 -21 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 206 -38 -21 208 -35 minecraft:calcite
execute if score #zs room matches 4 run fill -21 210 -35 -21 210 -30 minecraft:prismarine
execute if score #zs room matches 4 run fill -27 208 -21 -23 209 -21 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill -28 210 -21 -23 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -33 209 -21 -29 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -50 201 -59 -50 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -57 -59 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -47 -35 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -46 -37 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -45 -38 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -45 -36 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -45 -28 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 -44 -28 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 -42 -27 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 -41 -26 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 -40 -25 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -39 -36 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 -39 -30 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -38 -31 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -45 -35 201 -39 minecraft:dirt
execute if score #zs room matches 4 run fill -35 202 -45 -35 202 -39 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -44 -36 201 -40 minecraft:dirt
execute if score #zs room matches 4 run fill -36 202 -44 -36 202 -40 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -44 -30 201 -40 minecraft:dirt
execute if score #zs room matches 4 run fill -34 202 -44 -30 202 -40 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -39 -31 201 -39 minecraft:dirt
execute if score #zs room matches 4 run fill -34 202 -39 -31 202 -39 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -54 -36 205 -53 minecraft:calcite
execute if score #zs room matches 4 run fill -37 206 -54 -36 206 -53 minecraft:podzol
execute if score #zs room matches 4 run fill -57 186 -60 -52 199 -50 minecraft:stone
execute if score #zs room matches 4 run fill -48 186 -60 -42 199 -56 minecraft:stone
execute if score #zs room matches 4 run fill -48 186 -54 -42 199 -48 minecraft:stone
execute if score #zs room matches 4 run fill -57 186 -48 -52 199 -41 minecraft:stone
execute if score #zs room matches 4 run fill -48 186 -46 -42 199 -41 minecraft:stone
execute if score #zs room matches 4 run fill -34 186 -36 -29 199 -30 minecraft:stone
execute if score #zs room matches 5 run fill -56 186 -59 -53 186 -51 minecraft:clay
execute if score #zs room matches 6 run fill -56 187 -59 -53 188 -51 minecraft:water
execute if score #zs room matches 7 run fill -56 189 -59 -53 201 -51 minecraft:air
execute if score #zs room matches 8 run fill -47 186 -59 -43 186 -57 minecraft:clay
execute if score #zs room matches 9 run fill -47 187 -59 -43 188 -57 minecraft:water
execute if score #zs room matches 9 run fill -47 189 -59 -43 201 -57 minecraft:air
execute if score #zs room matches 9 run fill -47 186 -53 -43 186 -49 minecraft:clay
execute if score #zs room matches 9 run fill -47 187 -53 -43 188 -49 minecraft:water
execute if score #zs room matches 9 run fill -47 189 -53 -43 201 -49 minecraft:air
execute if score #zs room matches 9 run fill -56 186 -47 -53 186 -42 minecraft:clay
execute if score #zs room matches 9 run fill -56 187 -47 -53 188 -42 minecraft:water
execute if score #zs room matches 9 run fill -56 189 -47 -53 201 -42 minecraft:air
execute if score #zs room matches 9 run fill -47 186 -45 -43 186 -42 minecraft:clay
execute if score #zs room matches 9 run fill -47 187 -45 -43 188 -42 minecraft:water
execute if score #zs room matches 9 run fill -47 189 -45 -43 201 -42 minecraft:air
execute if score #zs room matches 10 run fill -33 186 -35 -30 186 -31 minecraft:clay
execute if score #zs room matches 10 run fill -33 187 -35 -30 188 -31 minecraft:water
execute if score #zs room matches 10 run fill -33 189 -35 -30 201 -31 minecraft:air
execute if score #zs room matches 10 run fill -25 199 -55 -22 199 -43 minecraft:clay
execute if score #zs room matches 10 run fill -25 200 -55 -22 200 -43 minecraft:water
execute if score #zs room matches 10 run fill -35 199 -51 -35 199 -49 minecraft:clay
execute if score #zs room matches 10 run fill -35 200 -51 -35 200 -49 minecraft:water
execute if score #zs room matches 10 run fill -40 199 -50 -39 199 -48 minecraft:clay
execute if score #zs room matches 10 run fill -40 200 -50 -39 200 -48 minecraft:water
execute if score #zs room matches 10 run fill -27 199 -45 -26 199 -44 minecraft:clay
execute if score #zs room matches 10 run fill -27 200 -45 -26 200 -44 minecraft:water
execute if score #zs room matches 10 run fill -26 199 -43 -26 199 -43 minecraft:clay
execute if score #zs room matches 10 run fill -26 200 -43 -26 200 -43 minecraft:water
execute if score #zs room matches 10 run fill -24 199 -40 -22 199 -37 minecraft:clay
execute if score #zs room matches 10 run fill -24 200 -40 -22 200 -37 minecraft:water
execute if score #zs room matches 10 run fill -27 199 -31 -27 199 -27 minecraft:clay
execute if score #zs room matches 10 run fill -27 200 -31 -27 200 -27 minecraft:water
execute if score #zs room matches 10 run fill -29 199 -28 -28 199 -27 minecraft:clay
execute if score #zs room matches 10 run fill -29 200 -28 -28 200 -27 minecraft:water
execute if score #zs room matches 10 run fill -37 200 -51 -36 200 -49 minecraft:spruce_planks
execute if score #zs room matches 10 run fill -38 200 -50 -38 200 -48 minecraft:spruce_planks
execute if score #zs room matches 10 run fill -26 200 -56 -22 200 -56 minecraft:sand
execute if score #zs room matches 10 run fill -26 200 -55 -26 200 -55 minecraft:sand
execute if score #zs room matches 10 run fill -27 200 -43 -27 200 -43 minecraft:sand
execute if score #zs room matches 10 run fill -26 200 -42 -22 200 -42 minecraft:sand
execute if score #zs room matches 10 run fill -25 200 -41 -22 200 -41 minecraft:sand
execute if score #zs room matches 10 run fill -25 200 -37 -25 200 -37 minecraft:sand
execute if score #zs room matches 10 run fill -30 200 -28 -30 200 -27 minecraft:sand
execute if score #zs room matches 10 run setblock -27 200 -31 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 10 run setblock -27 200 -30 minecraft:seagrass
execute if score #zs room matches 10 run setblock -27 200 -29 minecraft:seagrass
execute if score #zs room matches 10 run setblock -27 200 -28 minecraft:seagrass
execute if score #zs room matches 10 run setblock -25 200 -55 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 10 run setblock -25 200 -47 minecraft:seagrass
execute if score #zs room matches 10 run setblock -25 200 -45 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 10 run setblock -24 200 -54 minecraft:seagrass
execute if score #zs room matches 10 run setblock -24 200 -52 minecraft:seagrass
execute if score #zs room matches 10 run setblock -24 200 -49 minecraft:seagrass
execute if score #zs room matches 10 run setblock -24 200 -48 minecraft:seagrass
execute if score #zs room matches 10 run setblock -24 200 -43 minecraft:seagrass
execute if score #zs room matches 10 run setblock -23 200 -55 minecraft:seagrass
execute if score #zs room matches 10 run setblock -23 200 -49 minecraft:seagrass
execute if score #zs room matches 10 run setblock -23 200 -47 minecraft:seagrass
execute if score #zs room matches 10 run setblock -22 200 -55 minecraft:seagrass
execute if score #zs room matches 10 run setblock -22 200 -54 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 10 run setblock -22 200 -47 minecraft:seagrass
execute if score #zs room matches 10 run setblock -22 200 -38 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 10 positioned -49 201 -57 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned -35 203 -42 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned -50 202 -53 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -46 201 -54 run function rlk:room/prop/fo_bench
execute if score #zs room matches 10 positioned -37 201 -57 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned -34 201 -36 run function rlk:room/prop/fo_crates
execute if score #zs room matches 10 positioned -50 201 -42 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned -52 201 -49 run function rlk:room/prop/fo_rock
execute if score #zs room matches 10 positioned -24 201 -24 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 10 positioned -37 202 -46 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -34 201 -59 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 10 positioned -39 201 -44 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -57 201 -42 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 10 positioned -57 201 -55 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 10 positioned -36 202 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -32 201 -47 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -39 201 -56 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -41 201 -42 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -43 201 -57 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -39 201 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -53 201 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -33 201 -22 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -57 201 -45 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -43 201 -47 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -40 201 -44 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -37 201 -55 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -29 201 -33 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -52 201 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -41 201 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -34 203 -44 run function rlk:room/prop/fo_white
execute if score #zs room matches 10 positioned -51 201 -53 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -31 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -28 201 -57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -39 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -57 201 -57 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -48 201 -50 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -36 201 -58 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 positioned -35 201 -31 run function rlk:room/prop/fo_flower
execute if score #zs room matches 10 run setblock -37 207 -54 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -36 207 -54 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -36 207 -53 minecraft:birch_leaves[persistent=true] keep
return 11
