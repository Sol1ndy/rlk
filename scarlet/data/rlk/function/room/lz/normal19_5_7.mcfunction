# 구역 건설 (normal19_5, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -20 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -33 200 10 -32 200 11 minecraft:calcite
execute if score #zs room matches 3 run fill -15 200 1 -12 200 4 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -33 200 10 -29 200 13 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -40 209 10 -40 210 15 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 210 12 -40 210 14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 209 11 -40 210 16 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 209 13 -40 210 18 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 201 8 -40 201 11 minecraft:calcite
execute if score #zs room matches 3 run fill -40 208 9 -40 210 13 minecraft:moss_block
execute if score #zs room matches 3 run fill -30 209 0 -26 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -36 209 0 -36 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -32 206 0 -30 208 0 minecraft:calcite
execute if score #zs room matches 3 run fill -25 208 19 -22 210 19 minecraft:calcite
execute if score #zs room matches 3 run fill -28 207 19 -23 208 19 minecraft:diorite
execute if score #zs room matches 3 run fill -35 210 19 -32 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -33 209 19 -29 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 209 3 -1 209 4 minecraft:diorite
execute if score #zs room matches 3 run fill -1 208 12 -1 208 12 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -1 208 0 -1 210 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 205 12 -1 206 12 minecraft:prismarine
execute if score #zs room matches 3 run fill -1 203 13 -1 205 17 minecraft:diorite
execute if score #zs room matches 3 run fill -1 209 13 -1 210 14 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -14 210 0 -11 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -17 210 0 -15 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -19 204 0 -17 205 0 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -9 210 0 -7 210 0 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -17 207 0 -14 207 0 minecraft:calcite
execute if score #zs room matches 3 run fill -20 209 19 -19 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -17 209 19 -13 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -19 203 19 -18 203 19 minecraft:calcite
execute if score #zs room matches 3 run fill -10 204 19 -8 205 19 minecraft:calcite
execute if score #zs room matches 3 run fill -2 204 19 -1 206 19 minecraft:calcite
execute if score #zs room matches 3 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 3 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -20 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 3 run fill -27 201 1 -26 201 2 minecraft:podzol
execute if score #zs room matches 3 run fill -17 201 1 -17 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -25 201 2 -25 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -4 201 2 -2 201 7 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 3 -26 201 4 minecraft:podzol
execute if score #zs room matches 3 run fill -24 201 4 -24 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -18 201 4 -18 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -23 201 5 -19 201 5 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 6 -5 201 7 minecraft:podzol
execute if score #zs room matches 3 run fill -2 201 8 -2 201 12 minecraft:podzol
execute if score #zs room matches 3 run fill -15 201 14 -15 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill -22 201 15 -16 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill -14 201 15 -14 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 16 -22 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 1 -18 201 1 minecraft:dirt
execute if score #zs room matches 4 run fill -25 202 1 -18 202 1 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 2 -18 201 3 minecraft:dirt
execute if score #zs room matches 4 run fill -24 202 2 -18 202 3 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 4 -19 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -23 202 4 -19 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 16 -15 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -21 202 16 -15 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 7 -31 206 8 minecraft:calcite
execute if score #zs room matches 4 run fill -32 207 7 -31 207 8 minecraft:podzol
execute if score #zs room matches 4 run fill -12 186 9 -4 199 15 minecraft:stone
execute if score #zs room matches 4 run fill -30 186 11 -25 199 19 minecraft:stone
execute if score #zs room matches 5 run fill -11 186 10 -5 186 14 minecraft:clay
execute if score #zs room matches 5 run fill -11 187 10 -5 188 14 minecraft:water
execute if score #zs room matches 5 run fill -11 189 10 -5 201 14 minecraft:air
execute if score #zs room matches 6 run fill -29 186 12 -26 186 18 minecraft:clay
execute if score #zs room matches 6 run fill -29 187 12 -26 188 18 minecraft:water
execute if score #zs room matches 6 run fill -29 189 12 -26 201 18 minecraft:air
execute if score #zs room matches 6 run fill -30 199 1 -28 199 3 minecraft:clay
execute if score #zs room matches 6 run fill -30 200 1 -28 200 3 minecraft:water
execute if score #zs room matches 6 run fill -27 199 3 -27 199 4 minecraft:clay
execute if score #zs room matches 6 run fill -27 200 3 -27 200 4 minecraft:water
execute if score #zs room matches 6 run fill -29 199 4 -28 199 4 minecraft:clay
execute if score #zs room matches 6 run fill -29 200 4 -28 200 4 minecraft:water
execute if score #zs room matches 6 run fill -33 199 12 -32 199 16 minecraft:clay
execute if score #zs room matches 6 run fill -33 200 12 -32 200 16 minecraft:water
execute if score #zs room matches 6 run fill -34 199 13 -34 199 16 minecraft:clay
execute if score #zs room matches 6 run fill -34 200 13 -34 200 16 minecraft:water
execute if score #zs room matches 6 run fill -39 199 15 -35 199 16 minecraft:clay
execute if score #zs room matches 6 run fill -39 200 15 -35 200 16 minecraft:water
execute if score #zs room matches 6 run fill -13 199 17 -8 199 18 minecraft:clay
execute if score #zs room matches 6 run fill -13 200 17 -8 200 18 minecraft:water
execute if score #zs room matches 6 run fill -31 200 1 -31 200 4 minecraft:sand
execute if score #zs room matches 6 run fill -30 200 4 -30 200 5 minecraft:sand
execute if score #zs room matches 6 run fill -29 200 5 -26 200 5 minecraft:sand
execute if score #zs room matches 6 run fill -34 200 11 -34 200 11 minecraft:sand
execute if score #zs room matches 6 run fill -35 200 13 -35 200 13 minecraft:sand
execute if score #zs room matches 6 run fill -33 200 17 -32 200 17 minecraft:sand
execute if score #zs room matches 6 run fill -7 200 17 -7 200 18 minecraft:sand
execute if score #zs room matches 6 run setblock -39 200 16 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock -37 200 15 minecraft:seagrass
execute if score #zs room matches 6 run setblock -35 200 15 minecraft:seagrass
execute if score #zs room matches 6 run setblock -35 200 16 minecraft:seagrass
execute if score #zs room matches 6 run setblock -34 200 14 minecraft:seagrass
execute if score #zs room matches 6 run setblock -34 200 15 minecraft:seagrass
execute if score #zs room matches 6 run setblock -30 200 1 minecraft:seagrass
execute if score #zs room matches 6 run setblock -29 200 2 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 6 run setblock -13 200 18 minecraft:seagrass
execute if score #zs room matches 6 positioned -14 201 10 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -36 201 4 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 6 positioned -6 201 9 run function rlk:room/prop/fo_crates
execute if score #zs room matches 6 positioned -34 201 10 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -23 201 15 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -21 203 16 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 6 positioned -13 201 6 run function rlk:room/prop/fo_rock
execute if score #zs room matches 6 positioned -27 201 8 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -28 201 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -24 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -12 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -17 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -33 201 2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -15 203 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -19 203 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -18 201 10 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -15 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -17 202 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -19 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -13 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -9 202 6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -38 201 1 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -8 201 16 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -37 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -39 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -20 201 7 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 run setblock -32 208 7 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -31 208 7 minecraft:short_grass keep
return 7
