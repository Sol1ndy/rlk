# 구역 건설 (root7_1, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -9 200 -11 -8 200 -10 minecraft:moss_block
execute if score #zs room matches 3 run fill -4 200 -15 0 200 -14 minecraft:gravel
execute if score #zs room matches 3 run fill 10 200 -12 13 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 8 200 -10 9 200 -7 minecraft:moss_block
execute if score #zs room matches 3 run fill -9 200 -11 -5 200 -8 minecraft:calcite
execute if score #zs room matches 3 run fill 7 200 -11 9 200 -9 minecraft:moss_block
execute if score #zs room matches 3 run fill -3 200 -19 1 200 -17 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 209 -1 -20 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 204 -19 -20 205 -16 minecraft:prismarine
execute if score #zs room matches 3 run fill -20 205 -6 -20 207 -6 minecraft:moss_block
execute if score #zs room matches 3 run fill -17 210 -20 -15 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -18 210 -20 -15 210 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -14 206 -20 -9 207 -20 minecraft:dark_prismarine
execute if score #zs room matches 3 run fill -17 210 -20 -14 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -19 202 -20 -16 202 -20 minecraft:calcite
execute if score #zs room matches 4 run fill -10 204 -1 -8 204 -1 minecraft:prismarine
execute if score #zs room matches 4 run fill -16 210 -1 -12 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill -9 207 -1 -5 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -3 202 -1 -2 205 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 210 -19 19 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -5 19 210 -4 minecraft:prismarine
execute if score #zs room matches 4 run fill 19 209 -10 19 210 -7 minecraft:prismarine
execute if score #zs room matches 4 run fill 15 202 -20 16 204 -20 minecraft:diorite
execute if score #zs room matches 4 run fill 13 204 -20 13 206 -20 minecraft:calcite
execute if score #zs room matches 4 run fill 16 210 -20 16 210 -20 minecraft:diorite
execute if score #zs room matches 4 run fill 3 209 -20 5 210 -20 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 4 run fill 13 210 -20 15 210 -20 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 13 210 -20 17 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 210 -1 13 210 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 12 205 -1 12 205 -1 minecraft:dark_prismarine
execute if score #zs room matches 4 run fill 8 210 -1 12 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 11 201 -1 16 203 -1 minecraft:prismarine
execute if score #zs room matches 4 run fill 6 209 -1 8 210 -1 minecraft:diorite
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 9 201 -19 15 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -18 8 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -18 16 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -17 7 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -17 17 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -16 13 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -8 -15 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -7 -19 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -6 -18 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -6 -10 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -5 -10 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -6 -15 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -6 -15 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -5 -18 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -5 -18 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -5 -12 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 -5 -12 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -19 2 205 -18 minecraft:calcite
execute if score #zs room matches 4 run fill 2 206 -19 2 206 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -18 5 205 -18 minecraft:calcite
execute if score #zs room matches 4 run fill 3 206 -18 5 206 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -19 5 205 -19 minecraft:diorite
execute if score #zs room matches 4 run fill 3 206 -19 5 206 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -19 -10 206 -18 minecraft:calcite
execute if score #zs room matches 4 run fill -11 207 -19 -10 207 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -18 -7 206 -18 minecraft:calcite
execute if score #zs room matches 4 run fill -9 207 -18 -7 207 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -19 -7 206 -19 minecraft:diorite
execute if score #zs room matches 4 run fill -9 207 -19 -7 207 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -6 199 -7 -6 199 -4 minecraft:clay
execute if score #zs room matches 4 run fill -6 200 -7 -6 200 -4 minecraft:water
execute if score #zs room matches 4 run fill -9 199 -6 -7 199 -4 minecraft:clay
execute if score #zs room matches 4 run fill -9 200 -6 -7 200 -4 minecraft:water
execute if score #zs room matches 4 run fill 7 199 -6 8 199 -5 minecraft:clay
execute if score #zs room matches 4 run fill 7 200 -6 8 200 -5 minecraft:water
execute if score #zs room matches 4 run fill 11 199 -6 11 199 -5 minecraft:clay
execute if score #zs room matches 4 run fill 11 200 -6 11 200 -5 minecraft:water
execute if score #zs room matches 4 run fill -5 199 -5 4 199 -4 minecraft:clay
execute if score #zs room matches 4 run fill -5 200 -5 4 200 -4 minecraft:water
execute if score #zs room matches 4 run fill 10 200 -6 10 200 -5 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 5 200 -5 6 200 -4 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 9 200 -5 9 200 -4 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -6 200 -8 -5 200 -8 minecraft:sand
execute if score #zs room matches 4 run fill -5 200 -7 -5 200 -7 minecraft:sand
execute if score #zs room matches 4 run fill -8 200 -3 -7 200 -3 minecraft:sand
execute if score #zs room matches 4 run setblock -9 200 -5 minecraft:seagrass
execute if score #zs room matches 4 run setblock -7 200 -5 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -5 200 -5 minecraft:seagrass
execute if score #zs room matches 4 run setblock -4 200 -5 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 4 run setblock -2 200 -4 minecraft:seagrass
execute if score #zs room matches 4 run setblock -1 200 -4 minecraft:seagrass
execute if score #zs room matches 4 run setblock 8 200 -5 minecraft:seagrass
execute if score #zs room matches 4 run setblock 11 200 -6 minecraft:seagrass
execute if score #zs room matches 4 positioned -15 202 -7 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned -15 201 -12 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 4 positioned 9 202 -19 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 1 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 6 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -10 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -6 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 1 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 7 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned -3 201 -2 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned 11 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -1 201 -12 run function rlk:room/prop/fo_flower
execute if score #zs room matches 4 positioned 6 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 8 202 -17 run function rlk:room/prop/fo_white
execute if score #zs room matches 4 positioned -14 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -2 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 5 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 run setblock -11 208 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -11 208 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -10 208 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -9 208 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -8 208 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -8 208 -18 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -7 208 -19 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 207 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 2 207 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 3 207 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 207 -19 minecraft:short_grass keep
execute if score #zs room matches 5 positioned -6 201 -13 run function rlk:room/prop/fo_tree
execute if score #zs room matches 5 positioned -17 201 -16 run function rlk:room/prop/fo_tree_b
execute if score #zs room matches 5 positioned -6 201 -11 run function rlk:room/prop/fo_flower
return 5
