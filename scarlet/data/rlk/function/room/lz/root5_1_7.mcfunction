# 구역 건설 (root5_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -13 200 5 -10 200 7 minecraft:calcite
execute if score #zs room matches 3 run fill -9 200 15 -6 200 16 minecraft:gravel
execute if score #zs room matches 3 run fill -8 200 2 -6 200 3 minecraft:gravel
execute if score #zs room matches 3 run fill -13 200 16 -10 200 17 minecraft:gravel
execute if score #zs room matches 3 run fill -11 200 -1 -7 200 2 minecraft:calcite
execute if score #zs room matches 3 run fill -20 209 -13 -20 209 -10 minecraft:prismarine
execute if score #zs room matches 3 run fill -20 209 -7 -20 210 -4 minecraft:calcite
execute if score #zs room matches 3 run fill -20 202 -20 -20 205 -16 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -20 204 -18 -20 206 -16 minecraft:prismarine
execute if score #zs room matches 3 run fill -1 207 -7 -1 208 -7 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -1 210 -7 -1 210 -2 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 205 -17 -1 207 -13 minecraft:diorite
execute if score #zs room matches 3 run fill -1 204 -12 -1 205 -12 minecraft:diorite
execute if score #zs room matches 3 run fill -1 209 -5 -1 210 -3 minecraft:diorite
execute if score #zs room matches 3 run fill -1 209 -9 -1 210 -7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -10 202 -20 -9 205 -20 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -8 203 -20 -7 206 -20 minecraft:prismarine
execute if score #zs room matches 3 run fill -15 209 -20 -11 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -16 201 -20 -16 204 -20 minecraft:prismarine
execute if score #zs room matches 3 run fill -9 209 -20 -7 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 210 4 -20 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 204 13 -20 206 16 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 205 4 -20 206 6 minecraft:calcite
execute if score #zs room matches 3 run fill -1 207 5 -1 209 7 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 209 11 -1 210 13 minecraft:calcite
execute if score #zs room matches 3 run fill -1 210 5 -1 210 9 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 203 7 -1 204 12 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -1 209 0 -1 209 2 minecraft:calcite
execute if score #zs room matches 3 run fill -1 209 14 -1 210 17 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 210 19 -18 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -12 206 19 -12 209 19 minecraft:diorite
execute if score #zs room matches 3 run fill -7 210 19 -5 210 19 minecraft:calcite
execute if score #zs room matches 3 run fill -3 204 19 -2 205 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -17 210 19 -17 210 19 minecraft:diorite
execute if score #zs room matches 3 run fill -1 208 19 -1 210 19 minecraft:calcite
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -18 201 -12 -16 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -11 -19 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -11 -15 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -7 -16 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -6 -16 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -6 -12 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -5 -13 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -2 -16 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -2 -2 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -1 -17 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 0 -18 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 0 -5 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 1 -19 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 5 -6 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 6 -6 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 7 -2 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -7 -18 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -7 -18 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -6 -17 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -6 -17 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -5 -16 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -5 -16 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -4 -18 201 -1 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -4 -18 202 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 0 -2 201 6 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 0 -2 202 6 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 5 -5 201 6 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 5 -5 202 6 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -17 -9 206 -16 minecraft:calcite
execute if score #zs room matches 4 run fill -10 207 -17 -9 207 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 5 -17 206 5 minecraft:calcite
execute if score #zs room matches 4 run fill -19 207 5 -17 207 5 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 6 -19 206 8 minecraft:calcite
execute if score #zs room matches 4 run fill -19 207 6 -19 207 8 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 6 -17 206 8 minecraft:diorite
execute if score #zs room matches 4 run fill -18 207 6 -17 207 8 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -16 -16 207 -15 minecraft:calcite
execute if score #zs room matches 4 run fill -17 208 -16 -16 208 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -4 -19 207 -1 minecraft:calcite
execute if score #zs room matches 4 run fill -19 208 -4 -19 208 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 0 -19 207 0 minecraft:diorite
execute if score #zs room matches 4 run fill -19 208 0 -19 208 0 minecraft:podzol
execute if score #zs room matches 4 run fill -5 199 -19 -2 199 -11 minecraft:clay
execute if score #zs room matches 4 run fill -5 200 -19 -2 200 -11 minecraft:water
execute if score #zs room matches 4 run fill -6 199 -12 -6 199 -12 minecraft:clay
execute if score #zs room matches 4 run fill -6 200 -12 -6 200 -12 minecraft:water
execute if score #zs room matches 4 run fill -4 199 -10 -2 199 -10 minecraft:clay
execute if score #zs room matches 4 run fill -4 200 -10 -2 200 -10 minecraft:water
execute if score #zs room matches 4 run fill -16 199 10 -15 199 12 minecraft:clay
execute if score #zs room matches 4 run fill -16 200 10 -15 200 12 minecraft:water
execute if score #zs room matches 4 run fill -6 200 -19 -6 200 -13 minecraft:sand
execute if score #zs room matches 4 run fill -6 200 -11 -6 200 -10 minecraft:sand
execute if score #zs room matches 4 run fill -5 200 -10 -5 200 -9 minecraft:sand
execute if score #zs room matches 4 run fill -4 200 -9 -2 200 -9 minecraft:sand
execute if score #zs room matches 4 run fill -17 200 10 -17 200 10 minecraft:sand
execute if score #zs room matches 4 run setblock -16 200 10 minecraft:seagrass
execute if score #zs room matches 4 run setblock -15 200 12 minecraft:seagrass
execute if score #zs room matches 4 run setblock -5 200 -19 minecraft:seagrass
execute if score #zs room matches 4 run setblock -3 200 -19 minecraft:seagrass
execute if score #zs room matches 4 run setblock -2 200 -19 minecraft:sea_pickle[pickles=3,waterlogged=true]
execute if score #zs room matches 4 run setblock -2 200 -10 minecraft:seagrass
execute if score #zs room matches 4 positioned -4 203 1 run function rlk:room/prop/fo_col_a
execute if score #zs room matches 4 positioned -6 201 -6 run function rlk:room/prop/fo_tree_c
execute if score #zs room matches 4 positioned -4 202 -2 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 4 positioned -2 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -15 201 0 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -5 201 -6 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -11 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -11 201 13 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -3 203 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -10 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -6 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -4 202 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -16 202 -1 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -4 201 14 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -11 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -17 201 14 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -11 201 -11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 run setblock -19 209 -4 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -19 209 -3 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -19 209 -2 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -19 209 -1 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -19 209 0 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -19 208 8 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -18 208 5 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -18 208 6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -17 209 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -17 209 -15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -17 208 5 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -17 208 6 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -17 208 8 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -16 209 -15 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -10 208 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -10 208 -16 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -9 208 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -9 208 -16 minecraft:birch_leaves[persistent=true] keep
return 5
