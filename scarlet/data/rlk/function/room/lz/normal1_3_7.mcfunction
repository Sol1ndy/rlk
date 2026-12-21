# 구역 건설 (normal1_3, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -2 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -2 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 -20 -2 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -19 209 -20 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -16 200 -17 -12 200 -14 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -9 200 -26 -8 200 -24 minecraft:calcite
execute if score #zs room matches 3 run fill -7 200 -33 -6 200 -31 minecraft:gravel
execute if score #zs room matches 3 run fill -12 200 -21 -9 200 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -5 200 -21 -3 200 -19 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -6 200 -34 -2 200 -33 minecraft:calcite
execute if score #zs room matches 3 run fill -10 200 -38 -7 200 -36 minecraft:calcite
execute if score #zs room matches 3 run fill -9 200 -27 -5 200 -24 minecraft:calcite
execute if score #zs room matches 3 run fill -20 206 -30 -20 206 -27 minecraft:diorite
execute if score #zs room matches 3 run fill -20 210 -40 -20 210 -38 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 207 -34 -20 208 -34 minecraft:prismarine
execute if score #zs room matches 3 run fill -20 209 -39 -20 210 -34 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 209 -40 -20 210 -35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 205 -31 -20 207 -28 minecraft:prismarine
execute if score #zs room matches 3 run fill -1 206 -22 -1 207 -21 minecraft:diorite
execute if score #zs room matches 3 run fill -1 201 -25 -1 203 -22 minecraft:diorite
execute if score #zs room matches 3 run fill -1 209 -39 -1 210 -37 minecraft:diorite
execute if score #zs room matches 3 run fill -20 204 -40 -15 205 -40 minecraft:prismarine
execute if score #zs room matches 3 run fill -13 209 -40 -13 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -19 209 -40 -15 210 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill -5 210 -40 -3 210 -40 minecraft:diorite
execute if score #zs room matches 3 run fill -12 209 -40 -10 210 -40 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 204 -19 -20 205 -14 minecraft:calcite
execute if score #zs room matches 3 run fill -20 209 -6 -20 210 -2 minecraft:prismarine
execute if score #zs room matches 3 run fill -20 203 -8 -20 203 -6 minecraft:calcite
execute if score #zs room matches 3 run fill -1 201 -11 -1 201 -6 minecraft:diorite
execute if score #zs room matches 3 run fill -1 209 -19 -1 210 -16 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 204 -14 -1 207 -10 minecraft:calcite
execute if score #zs room matches 3 run fill -14 210 -1 -11 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -8 205 -1 -5 205 -1 minecraft:diorite
execute if score #zs room matches 3 run fill -16 207 -1 -12 207 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -13 210 -1 -13 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -39 -2 210 -21 minecraft:air
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -2 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -12 201 -34 -10 201 -34 minecraft:podzol
execute if score #zs room matches 3 run fill -13 201 -33 -12 201 -33 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 -33 -10 201 -32 minecraft:podzol
execute if score #zs room matches 3 run fill -13 201 -32 -13 201 -29 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 -31 -9 201 -28 minecraft:podzol
execute if score #zs room matches 3 run fill -12 201 -28 -10 201 -28 minecraft:podzol
execute if score #zs room matches 3 run fill -13 201 -11 -11 201 -11 minecraft:podzol
execute if score #zs room matches 3 run fill -12 201 -10 -9 201 -10 minecraft:podzol
execute if score #zs room matches 3 run fill -12 201 -9 -12 201 -3 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 -9 -9 201 -8 minecraft:podzol
execute if score #zs room matches 3 run fill -8 201 -8 -8 201 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 -5 -9 201 -4 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -4 -10 201 -4 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -3 -11 201 -3 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -33 -11 201 -31 minecraft:dirt
execute if score #zs room matches 3 run fill -11 202 -33 -11 202 -31 minecraft:podzol
execute if score #zs room matches 3 run fill -12 201 -32 -12 201 -31 minecraft:dirt
execute if score #zs room matches 3 run fill -12 202 -32 -12 202 -31 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 -31 -10 201 -29 minecraft:dirt
execute if score #zs room matches 3 run fill -10 202 -31 -10 202 -29 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -9 -10 201 -8 minecraft:dirt
execute if score #zs room matches 3 run fill -11 202 -9 -10 202 -8 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -7 -11 201 -7 minecraft:dirt
execute if score #zs room matches 3 run fill -11 202 -7 -11 202 -7 minecraft:podzol
execute if score #zs room matches 3 run fill -9 201 -12 -8 206 -11 minecraft:calcite
execute if score #zs room matches 3 run fill -9 207 -12 -8 207 -11 minecraft:podzol
execute if score #zs room matches 3 run fill -12 201 -30 -11 207 -29 minecraft:calcite
execute if score #zs room matches 3 run fill -12 208 -30 -11 208 -29 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 -7 -9 207 -6 minecraft:diorite
execute if score #zs room matches 3 run fill -10 208 -7 -9 208 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -6 -11 207 -5 minecraft:diorite
execute if score #zs room matches 3 run fill -11 208 -6 -11 208 -5 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 -5 -10 207 -5 minecraft:diorite
execute if score #zs room matches 3 run fill -10 208 -5 -10 208 -5 minecraft:podzol
execute if score #zs room matches 3 run fill -8 186 -40 -1 199 -33 minecraft:stone
execute if score #zs room matches 3 run fill -20 186 -9 -14 199 -1 minecraft:stone
execute if score #zs room matches 3 run fill -7 186 -39 -2 186 -34 minecraft:clay
execute if score #zs room matches 3 run fill -7 187 -39 -2 188 -34 minecraft:water
execute if score #zs room matches 3 run fill -7 189 -39 -2 201 -34 minecraft:air
execute if score #zs room matches 3 run fill -19 186 -8 -15 186 -2 minecraft:clay
execute if score #zs room matches 3 run fill -19 187 -8 -15 188 -2 minecraft:water
execute if score #zs room matches 3 run fill -19 189 -8 -15 201 -2 minecraft:air
execute if score #zs room matches 3 run fill -7 199 -31 -6 199 -30 minecraft:clay
execute if score #zs room matches 4 run fill -7 200 -31 -6 200 -30 minecraft:water
execute if score #zs room matches 4 run fill -8 199 -27 -7 199 -27 minecraft:clay
execute if score #zs room matches 4 run fill -8 200 -27 -7 200 -27 minecraft:water
execute if score #zs room matches 4 run fill -9 199 -26 -8 199 -25 minecraft:clay
execute if score #zs room matches 4 run fill -9 200 -26 -8 200 -25 minecraft:water
execute if score #zs room matches 4 run fill -19 199 -24 -15 199 -11 minecraft:clay
execute if score #zs room matches 4 run fill -19 200 -24 -15 200 -11 minecraft:water
execute if score #zs room matches 4 run fill -14 199 -15 -11 199 -13 minecraft:clay
execute if score #zs room matches 4 run fill -14 200 -15 -11 200 -13 minecraft:water
execute if score #zs room matches 4 run fill -14 199 -12 -13 199 -12 minecraft:clay
execute if score #zs room matches 4 run fill -14 200 -12 -13 200 -12 minecraft:water
execute if score #zs room matches 4 run fill -14 199 -11 -14 199 -11 minecraft:clay
execute if score #zs room matches 4 run fill -14 200 -11 -14 200 -11 minecraft:water
execute if score #zs room matches 4 run fill -6 200 -29 -5 200 -29 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -7 200 -28 -6 200 -28 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -14 200 -25 -14 200 -25 minecraft:sand
execute if score #zs room matches 4 run setblock -19 200 -24 minecraft:seagrass
execute if score #zs room matches 4 run setblock -18 200 -24 minecraft:seagrass
execute if score #zs room matches 4 run setblock -18 200 -19 minecraft:seagrass
execute if score #zs room matches 4 run setblock -18 200 -12 minecraft:seagrass
execute if score #zs room matches 4 run setblock -17 200 -22 minecraft:seagrass
execute if score #zs room matches 4 run setblock -17 200 -20 minecraft:seagrass
execute if score #zs room matches 4 run setblock -17 200 -18 minecraft:seagrass
execute if score #zs room matches 4 run setblock -17 200 -15 minecraft:seagrass
execute if score #zs room matches 4 run setblock -17 200 -13 minecraft:seagrass
execute if score #zs room matches 4 run setblock -16 200 -15 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -15 200 -24 minecraft:seagrass
execute if score #zs room matches 4 run setblock -15 200 -17 minecraft:seagrass
execute if score #zs room matches 4 run setblock -13 200 -14 minecraft:seagrass
execute if score #zs room matches 5 positioned -5 201 -24 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -4 201 -21 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -14 201 -35 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 6 positioned -3 201 -2 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -8 201 -39 run function rlk:room/prop/fo_ruin_z
execute if score #zs room matches 6 positioned -3 201 -27 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -10 202 -32 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -15 201 -32 run function rlk:room/prop/fo_pipe_z
execute if score #zs room matches 6 positioned -3 201 -34 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -12 201 -27 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -18 201 -29 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -5 201 -11 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -11 201 -25 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -19 201 -25 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -13 202 -29 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -17 201 -39 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -11 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -3 201 -7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -4 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -14 201 -21 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -18 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -14 201 -3 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -4 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -14 201 -4 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -10 201 -20 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 run setblock -12 209 -30 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -12 209 -29 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -11 209 -30 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -10 209 -6 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -9 208 -11 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -9 209 -7 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -8 208 -12 minecraft:birch_leaves[persistent=true] keep
return 7
