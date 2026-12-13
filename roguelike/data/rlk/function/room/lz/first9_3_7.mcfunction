# 구역 건설 (first9_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -21 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -37 200 -27 -36 200 -25 minecraft:calcite
execute if score #zs room matches 4 run fill -35 200 -18 -31 200 -17 minecraft:moss_block
execute if score #zs room matches 4 run fill -30 200 -6 -29 200 -3 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -39 200 -21 -38 200 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -40 201 -30 -40 202 -29 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 201 -36 -40 204 -32 minecraft:calcite
execute if score #zs room matches 4 run fill -40 206 -21 -40 209 -21 minecraft:prismarine
execute if score #zs room matches 4 run fill -26 203 -40 -23 206 -40 minecraft:diorite
execute if score #zs room matches 4 run fill -40 208 -20 -40 209 -18 minecraft:prismarine
execute if score #zs room matches 4 run fill -40 201 -5 -40 203 -3 minecraft:calcite
execute if score #zs room matches 4 run fill -21 205 -14 -21 208 -13 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 210 -8 -21 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 201 -13 -21 201 -13 minecraft:diorite
execute if score #zs room matches 4 run fill -21 201 -6 -21 202 -6 minecraft:calcite
execute if score #zs room matches 4 run fill -27 209 -1 -24 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -22 203 -1 -21 203 -1 minecraft:diorite
execute if score #zs room matches 4 run fill -28 209 -1 -24 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -39 210 -1 -36 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -25 202 -1 -25 205 -1 minecraft:calcite
execute if score #zs room matches 4 run fill -27 202 -1 -27 204 -1 minecraft:diorite
execute if score #zs room matches 4 run fill -1 205 -27 -1 206 -22 minecraft:prismarine
execute if score #zs room matches 4 run fill -1 210 -36 -1 210 -34 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 207 -35 -1 210 -33 minecraft:moss_block
execute if score #zs room matches 4 run fill -17 201 -40 -12 203 -40 minecraft:diorite
execute if score #zs room matches 4 run fill -11 204 -40 -10 205 -40 minecraft:calcite
execute if score #zs room matches 4 run fill -13 209 -40 -9 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -4 210 -21 -3 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 201 -21 -16 202 -21 minecraft:diorite
execute if score #zs room matches 4 run fill -7 210 -21 -4 210 -21 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -7 209 -21 -6 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -39 201 -39 -38 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 -39 -29 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -36 -37 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 -36 -31 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -35 -38 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -35 -32 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 -35 -30 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -34 -35 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -27 -14 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -26 -18 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -26 -14 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -25 -19 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -25 -14 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -24 -20 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -21 -21 201 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -10 -35 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -9 -39 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -9 -33 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -33 201 -8 -32 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -7 -34 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -6 -37 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -39 -31 201 -37 minecraft:dirt
execute if score #zs room matches 4 run fill -37 202 -39 -31 202 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -36 -32 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill -36 202 -36 -32 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -25 -15 201 -22 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 -25 -15 202 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -24 -19 201 -22 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -24 -19 202 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -24 -16 201 -22 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -24 -16 202 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -23 -17 201 -22 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -23 -17 202 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -9 -36 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill -38 202 -9 -36 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -8 -39 201 -7 minecraft:dirt
execute if score #zs room matches 4 run fill -39 202 -8 -39 202 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -8 -34 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill -35 202 -8 -34 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -7 -37 201 -7 minecraft:dirt
execute if score #zs room matches 4 run fill -37 202 -7 -37 202 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -6 -38 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -38 202 -6 -38 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -7 -38 202 -7 minecraft:dirt
execute if score #zs room matches 4 run fill -38 203 -7 -38 203 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -6 -39 202 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -39 203 -6 -39 203 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 -10 -30 205 -9 minecraft:calcite
execute if score #zs room matches 5 run fill -31 206 -10 -30 206 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -39 -8 207 -39 minecraft:calcite
execute if score #zs room matches 5 run fill -11 208 -39 -8 208 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -26 -16 207 -25 minecraft:calcite
execute if score #zs room matches 5 run fill -17 208 -26 -16 208 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -25 -18 207 -24 minecraft:calcite
execute if score #zs room matches 5 run fill -18 208 -25 -18 208 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -24 -17 207 -24 minecraft:calcite
execute if score #zs room matches 5 run fill -17 208 -24 -17 208 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -4 -39 207 -2 minecraft:calcite
execute if score #zs room matches 5 run fill -39 208 -4 -39 208 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -38 -8 207 -37 minecraft:diorite
execute if score #zs room matches 5 run fill -11 208 -38 -8 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -12 186 -33 -7 199 -21 minecraft:stone
execute if score #zs room matches 6 run fill -40 186 -21 -33 199 -13 minecraft:stone
execute if score #zs room matches 7 run fill -11 186 -32 -8 186 -22 minecraft:clay
execute if score #zs room matches 7 run fill -11 187 -32 -8 188 -22 minecraft:water
execute if score #zs room matches 7 run fill -11 189 -32 -8 201 -22 minecraft:air
execute if score #zs room matches 7 run fill -39 186 -20 -34 186 -14 minecraft:clay
execute if score #zs room matches 7 run fill -39 187 -20 -34 188 -14 minecraft:water
execute if score #zs room matches 7 run fill -39 189 -20 -34 201 -14 minecraft:air
execute if score #zs room matches 8 run fill -28 199 -39 -23 199 -37 minecraft:clay
execute if score #zs room matches 8 run fill -28 200 -39 -23 200 -37 minecraft:water
execute if score #zs room matches 8 run fill -4 199 -37 -2 199 -25 minecraft:clay
execute if score #zs room matches 8 run fill -4 200 -37 -2 200 -25 minecraft:water
execute if score #zs room matches 8 run fill -28 199 -36 -24 199 -36 minecraft:clay
execute if score #zs room matches 8 run fill -28 200 -36 -24 200 -36 minecraft:water
execute if score #zs room matches 8 run fill -5 199 -36 -5 199 -26 minecraft:clay
execute if score #zs room matches 8 run fill -5 200 -36 -5 200 -26 minecraft:water
execute if score #zs room matches 8 run fill -25 199 -26 -24 199 -22 minecraft:clay
execute if score #zs room matches 8 run fill -25 200 -26 -24 200 -22 minecraft:water
execute if score #zs room matches 8 run fill -29 199 -25 -26 199 -23 minecraft:clay
execute if score #zs room matches 8 run fill -29 200 -25 -26 200 -23 minecraft:water
execute if score #zs room matches 8 run fill -23 199 -25 -23 199 -23 minecraft:clay
execute if score #zs room matches 8 run fill -23 200 -25 -23 200 -23 minecraft:water
execute if score #zs room matches 8 run fill -28 199 -22 -26 199 -22 minecraft:clay
execute if score #zs room matches 8 run fill -28 200 -22 -26 200 -22 minecraft:water
execute if score #zs room matches 8 run fill -27 199 -19 -22 199 -17 minecraft:clay
execute if score #zs room matches 8 run fill -27 200 -19 -22 200 -17 minecraft:water
execute if score #zs room matches 8 run fill -27 199 -16 -27 199 -8 minecraft:clay
execute if score #zs room matches 8 run fill -27 200 -16 -27 200 -8 minecraft:water
execute if score #zs room matches 8 run fill -22 200 -39 -22 200 -36 minecraft:sand
execute if score #zs room matches 8 run fill -5 200 -38 -2 200 -38 minecraft:sand
execute if score #zs room matches 8 run fill -6 200 -37 -5 200 -37 minecraft:sand
execute if score #zs room matches 8 run fill -23 200 -36 -23 200 -35 minecraft:sand
execute if score #zs room matches 8 run fill -6 200 -36 -6 200 -35 minecraft:sand
execute if score #zs room matches 8 run fill -29 200 -35 -24 200 -35 minecraft:sand
execute if score #zs room matches 8 run fill -25 200 -27 -25 200 -27 minecraft:sand
execute if score #zs room matches 8 run fill -22 200 -26 -22 200 -25 minecraft:sand
execute if score #zs room matches 8 run fill -5 200 -25 -5 200 -24 minecraft:sand
execute if score #zs room matches 8 run fill -30 200 -24 -30 200 -23 minecraft:sand
execute if score #zs room matches 8 run fill -4 200 -24 -2 200 -24 minecraft:sand
execute if score #zs room matches 8 run fill -22 200 -23 -22 200 -22 minecraft:sand
execute if score #zs room matches 8 run fill -23 200 -22 -23 200 -20 minecraft:sand
execute if score #zs room matches 8 run fill -27 200 -21 -26 200 -20 minecraft:sand
execute if score #zs room matches 8 run fill -28 200 -20 -28 200 -7 minecraft:sand
execute if score #zs room matches 8 run fill -25 200 -20 -24 200 -20 minecraft:sand
execute if score #zs room matches 8 run fill -22 200 -20 -22 200 -20 minecraft:sand
execute if score #zs room matches 8 run fill -27 200 -7 -27 200 -7 minecraft:sand
execute if score #zs room matches 8 run setblock -27 200 -16 minecraft:seagrass
execute if score #zs room matches 8 run setblock -26 200 -22 minecraft:seagrass
execute if score #zs room matches 8 run setblock -25 200 -23 minecraft:seagrass
execute if score #zs room matches 8 run setblock -25 200 -19 minecraft:seagrass
execute if score #zs room matches 8 run setblock -25 200 -18 minecraft:seagrass
execute if score #zs room matches 8 run setblock -24 200 -38 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 8 run setblock -24 200 -25 minecraft:seagrass
execute if score #zs room matches 8 run setblock -5 200 -34 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 8 run setblock -4 200 -34 minecraft:seagrass
execute if score #zs room matches 8 run setblock -4 200 -33 minecraft:seagrass
execute if score #zs room matches 8 run setblock -4 200 -32 minecraft:seagrass
execute if score #zs room matches 8 run setblock -4 200 -30 minecraft:seagrass
execute if score #zs room matches 8 run setblock -4 200 -27 minecraft:seagrass
execute if score #zs room matches 8 run setblock -3 200 -36 minecraft:seagrass
execute if score #zs room matches 8 run setblock -3 200 -35 minecraft:seagrass
execute if score #zs room matches 8 run setblock -2 200 -25 minecraft:seagrass
execute if score #zs room matches 8 positioned -15 201 -32 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 8 positioned -37 202 -36 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 8 positioned -39 201 -24 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 8 positioned -24 201 -30 run function rlk:room/prop/fo_tree_c
execute if score #zs room matches 8 positioned -19 201 -34 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 8 positioned -16 203 -22 run function rlk:room/prop/fo_lamp2
execute if score #zs room matches 8 positioned -20 201 -39 run function rlk:room/prop/fo_ruin_x
execute if score #zs room matches 8 positioned -12 201 -33 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 8 positioned -12 201 -25 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned -36 201 -26 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 8 positioned -36 201 -21 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 8 positioned -12 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -27 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -25 201 -4 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -38 202 -39 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -37 201 -26 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -26 201 -20 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -35 201 -23 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -30 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -37 201 -26 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -39 201 -14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -7 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -21 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -37 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -23 201 -30 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -35 201 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -26 201 -32 run function rlk:room/prop/fo_white
execute if score #zs room matches 8 positioned -13 201 -32 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -12 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -22 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -31 201 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -13 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -23 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -16 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -31 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 8 positioned -30 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -13 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -34 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 run setblock -39 209 -4 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -31 207 -10 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -31 207 -9 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -30 207 -10 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -30 207 -9 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -18 209 -25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -18 209 -24 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -17 209 -26 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -17 209 -25 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -16 209 -25 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -11 209 -38 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -11 209 -37 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -10 209 -39 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -10 209 -38 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -10 209 -37 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -9 209 -39 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -9 209 -38 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -9 209 -37 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -8 209 -39 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -8 209 -38 minecraft:short_grass keep
return 9
